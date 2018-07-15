From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20171219 -> 20180710
Date: Sun, 15 Jul 2018 09:11:44 +0000
Message-ID: <43476.c405077926@nixpkgs.nixlore.dev>
In-Reply-To: <43476@nixpkgs.nixlore.dev>
References: <43476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43476#issuecomment-405077926
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright the arch packager for sage has already figured this out: https://groups.google.com/forum/#!msg/sage-packaging/KD0H2kzE1Z4/McOrPorxBQAJ

Apparently eclib fails to install that header (which is why the build time checks pass but usage after installation fails). We need to apply https://github.com/JohnCremona/eclib/pull/42. I'll open a new PR for that.
