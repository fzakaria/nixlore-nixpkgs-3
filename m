From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcftools: init at 1.3.1
Date: Thu, 23 Jun 2016 23:06:42 +0000
Message-ID: <16379.c228211952@nixpkgs.nixlore.dev>
In-Reply-To: <16379@nixpkgs.nixlore.dev>
References: <16379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16379#issuecomment-228211952
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @nckx I think I got it but before upload all I have two question.
- Where is the best place for htslib? applications/science/biology/... or  development/libraries/science/biology/...
- Only installing samtools or bftools linked to htslib but without a explicit htslib installation I can't use bgzip, tabix and htsfile commands. Did I do something wrong?

Thanks in advance.
