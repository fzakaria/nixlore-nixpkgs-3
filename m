From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Mon, 27 May 2019 05:50:47 +0000
Message-ID: <61606.c496086061@nixpkgs.nixlore.dev>
In-Reply-To: <61606@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#issuecomment-496086061
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, a number of python packages hardcode

How many ? If many we could bump jsonschema while keeping the version of 2.6 at the same time. I am not fond of patching the requirement since it may induce some other problems.
