From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: add patch for CVE-2019-13720
Date: Mon, 04 Nov 2019 21:27:57 +0000
Message-ID: <72794.c549555023@nixpkgs.nixlore.dev>
In-Reply-To: <72794@nixpkgs.nixlore.dev>
References: <72794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72794#issuecomment-549555023
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meh, still broken: Does fetchpatch provide an option to remove the directory prefix (a/b) after adding the extraPrefix?
