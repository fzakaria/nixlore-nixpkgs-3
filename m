From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 1.4.0 -> 1.7.1
Date: Thu, 26 Dec 2019 02:12:37 +0000
Message-ID: <76123.rc361351572@nixpkgs.nixlore.dev>
In-Reply-To: <76123.patch.97970c17ca55@nixpkgs.nixlore.dev>
References: <76123@nixpkgs.nixlore.dev> <76123.patch.97970c17ca55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76123#discussion_r361351572
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/data.nix b/pkgs/tools/admin/pulumi/data.nix
> @@ -1,50 +1,50 @@
> [...]
> +        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v1.4.1-linux-amd64.tar.gz";
> +        sha256 = "1dknf3m647lw0jni604a483g7sgc20rcr6p4iyq0xj0qsxlr054m";
>        }
>        {
> -        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v1.7.0-linux-amd64.tar.gz";
> -        sha256 = "1qw90l7h8yn06bz2l2995nbrc3svs223dm3ys1807amj4n2jyfwb";
> +        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v1.17.0-linux-amd64.tar.gz";
> +        sha256 = "1n90w9s8652ni6rh4bm4zf2fpwv0g54wwz86fgmzw0p48ash1dl2";

```
hash mismatch in fixed-output derivation '/nix/store/b9kngg05l9c4jd9h7vbbmqphnpy1b7vv-pulumi-resource-aws-v1.17.0-linux-amd64.tar.gz':
  wanted: sha256:1n90w9s8652ni6rh4bm4zf2fpwv0g54wwz86fgmzw0p48ash1dl2
  got:    sha256:12y8nf2kwqma0c5lj3rvbiih2jnrk6kx8kqc5r5njy64gvps5g6k
```
