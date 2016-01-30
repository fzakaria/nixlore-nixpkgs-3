From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make efivarfs read-only by default
Date: Sat, 30 Jan 2016 22:01:10 +0000
Message-ID: <12697.c177316094@nixpkgs.nixlore.dev>
In-Reply-To: <12697@nixpkgs.nixlore.dev>
References: <12697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12697#issuecomment-177316094
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heydojo the question is what's the cost/benefit ratio? How many people even know about the bug linked in the topic, first of all? Are the people who don't know going to know to press the long power button to test if their EFI is implemented properly? Furthermore, what is the benefit of having it be RW by default? To make a couple of rarely used programs a little more convenient? Given the potential downsides, the difficulty of discovering the problem in the first place, and the dubious benefits of keeping RW turned on by default, it seems weird to me to advocate keeping it on by default. It feels like a violation of least-privilege that could be fairly costly in (admittedly very few, but not zero) real scenarios.

What are your reasons for wanting it on by default?
