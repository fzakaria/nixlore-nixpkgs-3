From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine not executing most binaries
Date: Fri, 25 Aug 2017 11:13:07 +0000
Message-ID: <28504.c324890239@nixpkgs.nixlore.dev>
In-Reply-To: <28504@nixpkgs.nixlore.dev>
References: <28504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28504#issuecomment-324890239
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the line "gstreamerSupport = false;" to your wineWow derivation to fix the "not an ELF" message. Simply a workaround for now, since the cause isn't known yet.
