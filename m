From: "kode54" <kode54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3cmd: ERROR: [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Tue, 01 May 2018 07:21:02 +0000
Message-ID: <8431.c385615030@nixpkgs.nixlore.dev>
In-Reply-To: <8431@nixpkgs.nixlore.dev>
References: <8431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8431#issuecomment-385615030
X-GitHub-Login: kode54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just thought I'd let anyone else using this tool with MacPorts know that you need to install the port `curl-ca-bundle` to make this sort of error go away.
