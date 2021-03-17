From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM nodelay option
Date: Wed, 17 Mar 2021 08:11:14 +0000
Message-ID: <65551.c800885761@nixpkgs.nixlore.dev>
In-Reply-To: <65551@nixpkgs.nixlore.dev>
References: <65551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65551#issuecomment-800885761
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also interested in setting `su`'s delay to 0 just like OP. Any way to do it?

you can see that the issue has been closed and the option nodelay has been added in that merge : https://github.com/NixOS/nixpkgs/pull/80896/files/dc1efa99a08eec9d56fcd55b2a182a601ab7608e#diff-a978e1441b38e12f4d684ab4f8cf2f1cbf5836629de4d41e30d0d5335adcde2e
