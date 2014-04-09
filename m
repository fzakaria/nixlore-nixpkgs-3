From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtxc_dxtn_s2tc: free s3tc implementation
Date: Wed, 09 Apr 2014 21:25:48 +0000
Message-ID: <2194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2194
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a patent-free implementation of the s3tc texture compression algorithm. I don't think it has any drawbacks over the patented one, so I think we could drop the other.

Also, I'm not sure if we should add it to the path by default, along with mesa. I think distros like Ubuntu install it by default. Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2194
base-commit: e856584e1a38688bcb5c2ad9153172111e62969b
