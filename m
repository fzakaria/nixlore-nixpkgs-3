From: "Baltoli" <Baltoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang link time optimization not working on OSX
Date: Thu, 08 Sep 2022 08:32:22 +0000
Message-ID: <19098.c1240400943@nixpkgs.nixlore.dev>
In-Reply-To: <19098@nixpkgs.nixlore.dev>
References: <19098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19098#issuecomment-1240400943
X-GitHub-Login: Baltoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still appears to be an issue. Disabling LTO on Darwin / arm64 is an interim fix for our project, but we'd like to be able to re-enable it for performance reasons.
