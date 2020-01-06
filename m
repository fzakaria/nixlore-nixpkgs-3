From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bash_is_built_without_=E2=80=8BPGRP=5FPIPE?=
Date: Mon, 06 Jan 2020 22:42:44 +0000
Message-ID: <77055.c571348190@nixpkgs.nixlore.dev>
In-Reply-To: <77055@nixpkgs.nixlore.dev>
References: <77055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77055#issuecomment-571348190
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm maybe `uname -r` is the culprit:

http://git.savannah.gnu.org/cgit/bash.git/tree/configure.ac#n1110
