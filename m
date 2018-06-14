From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.60 -> 1.4.65
Date: Thu, 14 Jun 2018 21:00:27 +0000
Message-ID: <42035.c397436636@nixpkgs.nixlore.dev>
In-Reply-To: <42035@nixpkgs.nixlore.dev>
References: <42035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42035#issuecomment-397436636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42035&attempt_id=d3944db1-eb79-49ee-8924-1fb2d3cb411b)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
-- Installing: /nix/store/kb0c0r075fwg7zc3363ka8r7hkzj0mjb-aws-sdk-cpp-1.4.65/lib/pkgconfig/aws-cpp-sdk-cloudsearch.pc
-- Installing: /nix/store/0xhwrs521s89p8fvzn0755v3aczxs8vb-aws-sdk-cpp-1.4.65-dev/include/aws/cloudsearch/CloudSearchClient.h
-- Installing: /nix/store/0xhwrs521s89p8fvzn0755v3aczxs8vb-aws-sdk-cpp-1.4.65-dev/include/aws/cloudsearch/CloudSearchEndpoint.h
-- Installing: /nix/store/0xhwrs521s89p8fvzn0755v3aczxs8vb-aws-sdk-cpp-1.4.65-dev/include/aws/cloudsearch/CloudSearchErrorMarshaller.h
-- Installing: /nix/store/0xhwrs521s89p8fvzn0755v3aczxs8vb-aws-sdk-cpp-1.4.65-dev/include/aws/cloudsearch/CloudSearchErrors.h
-- Installing: /nix/store/0xhwrs521s89p8fvzn0755v3aczxs8vb-aws-sdk-cpp-1.4.65-dev/include/aws/cloudsearch/CloudSearchRequest.h
-- Installing: /nix/store/0xhwrs521s89p8fvzn0755v3aczxs8vb-aws-sdk-cpp-1.4.65-dev/include/aws/cloudsearch/CloudSearch_EXPORTS.h
-- Installing: /nix/store/0xhwrs521s89p8fvzn0755v3aczxs8vb-aws-sdk-cpp-1.4.65-dev/include/aws/cloudsearch/model/AccessPoliciesStatus.h
building of '/nix/store/p4g2brlxy7mlh5qfzdaac7yaxslqp4bq-aws-sdk-cpp-1.4.65.drv' timed out after 3600 seconds
error: build of '/nix/store/p4g2brlxy7mlh5qfzdaac7yaxslqp4bq-aws-sdk-cpp-1.4.65.drv' failed
```
