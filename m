From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos docs: Update installation partitioner instructions
Date: Thu, 10 May 2018 13:11:09 +0000
Message-ID: <39942.rc187324662@nixpkgs.nixlore.dev>
In-Reply-To: <39942.patch.c52745a11ed9@nixpkgs.nixlore.dev>
References: <39942@nixpkgs.nixlore.dev> <39942.patch.c52745a11ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39942#discussion_r187324662
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -108,8 +108,9 @@
>  > 1      # <lineannotation>(make it a partition number 1)</lineannotation>
>  >        # <lineannotation>(press enter to accept the default)</lineannotation>
>  >        # <lineannotation>(press enter to accept the default and use the rest of the remaining space)</lineannotation>
> -> a      # <lineannotation>(make the partition bootable)</lineannotation>
>  > x      # <lineannotation>(enter expert mode)</lineannotation>
> +> A      # <lineannotation>(make the partition bootable)</lineannotation>
> +> 1      # <lineannotation>(...partition one, the boot partition)</lineannotation>

Was partition 1 no the root partition in this example?
