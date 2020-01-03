From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny: init at 0.5.1
Date: Fri, 03 Jan 2020 12:01:11 +0000
Message-ID: <76868.c570553811@nixpkgs.nixlore.dev>
In-Reply-To: <76868@nixpkgs.nixlore.dev>
References: <76868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76868#issuecomment-570553811
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build doesn't work for me:

```
builder for '/nix/store/ax1wxqrcdkyivg946rp4y8n2pifp1717-tiny-0.5.0-vendor.drv' failed with exit code 1; last 10 log lines:
  unpacking source archive /nix/store/7yw0hg7xxqcxid4qbdfjs00bn7304lz0-source
  source root is source
  patching sources
  installing
  
  ERROR: The Cargo.lock file doesn't exist
  
  Cargo.lock is needed to make sure that cargoSha256 doesn't change
  when the registry is updated.
```
