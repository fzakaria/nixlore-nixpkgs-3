From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: setuptools can fetch from PyPI
Date: Tue, 02 May 2017 08:04:31 +0000
Message-ID: <25428.c298542531@nixpkgs.nixlore.dev>
In-Reply-To: <25428@nixpkgs.nixlore.dev>
References: <25428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25428#issuecomment-298542531
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools will blindly run easy_install for missing setup_requires dependencies
