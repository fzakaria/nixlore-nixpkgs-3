From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mcelog: add utillinux as dependency
Date: Fri, 02 Sep 2016 07:16:53 +0000
Message-ID: <18205.c244301370@nixpkgs.nixlore.dev>
In-Reply-To: <18205@nixpkgs.nixlore.dev>
References: <18205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18205#issuecomment-244301370
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mcelog seems to repeat the kernel messages back into the journal with logger. Not sure how useful that feature is (I'm new to mcelog though), but that's an upstream issue. We as packagers should just make sure the program has all its needed inputs.
