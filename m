From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micawber: init at 0.3.5
Date: Wed, 14 Feb 2018 01:43:19 +0000
Message-ID: <34948.c365468086@nixpkgs.nixlore.dev>
In-Reply-To: <34948@nixpkgs.nixlore.dev>
References: <34948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34948#issuecomment-365468086
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting `checkPhase = "${python.interpreter} runtests.py";` and see if tests run successfully. You'll probably need to add some dependencies to `buildInputs`.
