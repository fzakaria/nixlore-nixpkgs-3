From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Sun, 17 Sep 2017 10:41:07 +0000
Message-ID: <29366.c330035079@nixpkgs.nixlore.dev>
In-Reply-To: <29366@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#issuecomment-330035079
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting email right is extremely hard, and the solution will not be in improving the separate pieces as these were not designed as a whole but are scattered everywhere. As an accomplished user, I find having a reproducible integrated solution in NixOS that embodies all best practices would be an extremely valuable building block. I just got a mail from someone asking me literally today. 

Using a namespace other than services.email does makes sens, so that people can educate themselves of the risk of this being abandoned at some point - but it is open source, so anyone can pick it up. I'd love this to be part of the NixOS experience of users as soon as possible in the most easy shape and form, because this is such a basic need of everyone. Look forward as well to see more features added by @qknight and @r-raymond, and willing to betatest and contribute.
