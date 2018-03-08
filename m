From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: also fix darwin
Date: Thu, 08 Mar 2018 22:36:06 +0000
Message-ID: <36576.c371648825@nixpkgs.nixlore.dev>
In-Reply-To: <36576@nixpkgs.nixlore.dev>
References: <36576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36576#issuecomment-371648825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36576&attempt_id=32f01491-cc2c-4ff0-9945-40cc7b3cf4cf)

Partial log (click to expand)
```
/nix/store/lqp0pygfr7dkiff9zcrixl1xjh1mxa3f-google-cloud-sdk-190.0.1/google-cloud-sdk/platform/gsutil/third_party/pyasn1-modules/test/crmf.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/lqp0pygfr7dkiff9zcrixl1xjh1mxa3f-google-cloud-sdk-190.0.1/google-cloud-sdk/platform/gsutil/third_party/pyasn1-modules/test/ocspreq.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/lqp0pygfr7dkiff9zcrixl1xjh1mxa3f-google-cloud-sdk-190.0.1/google-cloud-sdk/platform/gsutil/third_party/pyasn1-modules/test/ocsprsp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/lqp0pygfr7dkiff9zcrixl1xjh1mxa3f-google-cloud-sdk-190.0.1/google-cloud-sdk/platform/gsutil/third_party/pyasn1-modules/test/pkcs1.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/lqp0pygfr7dkiff9zcrixl1xjh1mxa3f-google-cloud-sdk-190.0.1/google-cloud-sdk/platform/gsutil/third_party/pyasn1-modules/test/pkcs10.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/lqp0pygfr7dkiff9zcrixl1xjh1mxa3f-google-cloud-sdk-190.0.1/google-cloud-sdk/platform/gsutil/third_party/pyasn1-modules/test/pkcs7.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/lqp0pygfr7dkiff9zcrixl1xjh1mxa3f-google-cloud-sdk-190.0.1/google-cloud-sdk/platform/gsutil/third_party/pyasn1-modules/test/pkcs8.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/lqp0pygfr7dkiff9zcrixl1xjh1mxa3f-google-cloud-sdk-190.0.1/google-cloud-sdk/platform/gsutil/third_party/pyasn1-modules/test/x509dump.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/lqp0pygfr7dkiff9zcrixl1xjh1mxa3f-google-cloud-sdk-190.0.1/google-cloud-sdk/platform/gsutil/third_party/rsa/speed.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/lqp0pygfr7dkiff9zcrixl1xjh1mxa3f-google-cloud-sdk-190.0.1
```
