From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.40 -> 1.4.50
Date: Thu, 17 May 2018 20:12:16 +0000
Message-ID: <40694.c389994942@nixpkgs.nixlore.dev>
In-Reply-To: <40694@nixpkgs.nixlore.dev>
References: <40694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40694#issuecomment-389994942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40694&attempt_id=51ac83c6-22e9-4bf7-8b3d-850be3f5e496)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
separating debug info from /nix/store/6vj35ancr7dc5swd82hk8iin7zzbbjmc-aws-sdk-cpp-1.4.50/lib/libaws-cpp-sdk-snowball.so (build ID 713f7e944e215d887564ecdfe0c63ec236b37ab9)
separating debug info from /nix/store/6vj35ancr7dc5swd82hk8iin7zzbbjmc-aws-sdk-cpp-1.4.50/lib/libaws-cpp-sdk-sms.so (build ID 744717f77b17af7a3358cd727156363f4d60c7ef)
separating debug info from /nix/store/6vj35ancr7dc5swd82hk8iin7zzbbjmc-aws-sdk-cpp-1.4.50/lib/libaws-cpp-sdk-shield.so (build ID 5c661bc4b0c835c188adf79c963ccb3b7a15ff0b)
separating debug info from /nix/store/6vj35ancr7dc5swd82hk8iin7zzbbjmc-aws-sdk-cpp-1.4.50/lib/libaws-cpp-sdk-servicediscovery.so (build ID 4429458d301133d266847adf833cc990cdf94818)
separating debug info from /nix/store/6vj35ancr7dc5swd82hk8iin7zzbbjmc-aws-sdk-cpp-1.4.50/lib/libaws-cpp-sdk-servicecatalog.so (build ID ba279e57885a4c3ea4859c5c13f50bef27b08cdb)
separating debug info from /nix/store/6vj35ancr7dc5swd82hk8iin7zzbbjmc-aws-sdk-cpp-1.4.50/lib/libaws-cpp-sdk-serverlessrepo.so (build ID 6b68691bf928c515f5c8008f125ebd9e98c10b62)
separating debug info from /nix/store/6vj35ancr7dc5swd82hk8iin7zzbbjmc-aws-sdk-cpp-1.4.50/lib/libaws-cpp-sdk-secretsmanager.so (build ID 03ec11c77047d6169d74f4fd383a34057104ccac)
separating debug info from /nix/store/6vj35ancr7dc5swd82hk8iin7zzbbjmc-aws-sdk-cpp-1.4.50/lib/libaws-cpp-sdk-sdb.so (build ID 49d80948e2ffb57abf3607365ba4eaa1db409c8c)
building of '/nix/store/75i2l4g234qnxi7gisanqc7ccqzxsmih-aws-sdk-cpp-1.4.50.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/75i2l4g234qnxi7gisanqc7ccqzxsmih-aws-sdk-cpp-1.4.50.drv' failed
```
