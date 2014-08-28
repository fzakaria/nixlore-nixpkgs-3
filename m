From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libxslt: Add lzma to build inputs.
Date: Thu, 28 Aug 2014 22:19:19 +0000
Message-ID: <3842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3842
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to build this on Linux until I added this patch (though it is available in the binary cache, so it got built somehow...).

See [log](https://gist.github.com/pmahoney/a40cec4f56d3801b09dc) for the build output from failing build and successful build after this patch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3842
base-commit: 844fd2553efb791197ca0cb9078cbcc4f441919f
