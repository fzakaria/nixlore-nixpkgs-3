From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Tue, 18 Feb 2020 09:38:25 +0000
Message-ID: <79548.c587367238@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-587367238
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo samtools 1.10 added more stringent rules about header parsing. See release notes on https://github.com/samtools/samtools/releases. Maybe also:
```
Examples of problems that will now be rejected include @SQ lines
with no SN: tag, and @RG or @PG lines with no ID: tag.
```
