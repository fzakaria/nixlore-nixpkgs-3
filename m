From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/filesender init
Date: Sun, 22 Mar 2020 14:42:47 +0000
Message-ID: <83077.c602218542@nixpkgs.nixlore.dev>
In-Reply-To: <83077@nixpkgs.nixlore.dev>
References: <83077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83077#issuecomment-602218542
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, FileSender requires a working installation of SImpleSAMLphp (step 4 in https://docs.filesender.org/v2.0/install/). However, SimpleSAMLphp has a lot of PHP dependencies and they should be installed with Composer: https://simplesamlphp.org/docs/development/simplesamlphp-install-repo It looks like a very deep rabbit hole to me.. I really don't know how to install this kind of PHP beast in NixOS. Any ideas? In addition, there's some npm stuff and I'm not familiar with that either, but probably nixpkgs has better support for that.

Alternatively, if FileSender can be installed without SimpleSAMLphp, that might be a good enough workaround.

I'm a bit stuck now. :confused:
