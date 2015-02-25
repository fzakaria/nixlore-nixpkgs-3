From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OracleJDK: use fetchurl instead of requireFile
Date: Wed, 25 Feb 2015 14:18:30 +0000
Message-ID: <6557.c75966498@nixpkgs.nixlore.dev>
In-Reply-To: <6557@nixpkgs.nixlore.dev>
References: <6557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6557#issuecomment-75966498
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question is what our goal is with "manual" activity:
1. Make it more painful for people to use proprietary software, because we don't think they should
2. Make it harder for people to accidentally use proprietary software without being aware of its license terms
3. "Cover our asses", and make sure that nobody could ever claim that nixpkgs is violating or aiding the violation of licenses

With 1, I think we're already pretty good at that ;)
With 2, I think it would be sufficient to have a simple autodownloader with a question-asking mechanism (either interactive or configuration) to ensure that people are aware
For 3, we can either go with 1 (easy but unpleasant), or 2 with additional measures to present actual licenses to users.
