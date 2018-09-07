From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How would I go about packaging the unfree projects?
Date: Fri, 07 Sep 2018 15:23:53 +0000
Message-ID: <46322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46322
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'd like to try to package MKL but it isn't free and requires registration in order to get access to the build script. I could use my login, but it seems like a bit of a hack (and a maintaining nix-org, or myself, could get in trouble for this). MKL is one of the fastest LAPACK libraries and, if available, is used as a backend to caffe and pytorch.

How does nixpkgs usually handle this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46322
