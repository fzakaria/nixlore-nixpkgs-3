From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra failing to start on 16.03
Date: Tue, 03 Mar 2020 13:12:28 +0000
Message-ID: <14540.c593943021@nixpkgs.nixlore.dev>
In-Reply-To: <14540@nixpkgs.nixlore.dev>
References: <14540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14540#issuecomment-593943021
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `--xvfb=Xvfb` works as a workaround. This shouldn't be the default, as Xdummy is faster.
