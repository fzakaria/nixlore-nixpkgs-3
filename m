From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium ssl certificates bogus
Date: Thu, 23 Feb 2017 04:31:03 +0000
Message-ID: <23100.c281891863@nixpkgs.nixlore.dev>
In-Reply-To: <23100@nixpkgs.nixlore.dev>
References: <23100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23100#issuecomment-281891863
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling token binding in chrome://flags fixes it. @maurer says it is a bug in Chromium.
