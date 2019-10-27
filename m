From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick6: 6.9.10-68 -> 6.9.10-69, imagemagick7: 7.0.8-68 -> 7.0.9-0
Date: Sun, 27 Oct 2019 15:40:51 +0000
Message-ID: <72098.c546706246@nixpkgs.nixlore.dev>
In-Reply-To: <72098@nixpkgs.nixlore.dev>
References: <72098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72098#issuecomment-546706246
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You were quicker than me :)

@ofborg build imagemagick
@ofborg build imagemagick7

Let's also test one of the package the previous update broke:

@ofborg build gscan2pdf
