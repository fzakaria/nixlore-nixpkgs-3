From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OverlayFS broken on NixOS Kernel 4.19 and 4.20
Date: Sat, 02 Feb 2019 14:02:11 +0000
Message-ID: <54509.c459967445@nixpkgs.nixlore.dev>
In-Reply-To: <54509@nixpkgs.nixlore.dev>
References: <54509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54509#issuecomment-459967445
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the suggestion to revert #52942 and go back to 4.14. Then we can see about alternative solutions to the test failures with 4.19.
