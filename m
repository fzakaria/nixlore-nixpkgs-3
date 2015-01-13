From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nodejs packages regression
Date: Tue, 13 Jan 2015 22:12:28 +0000
Message-ID: <5751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5751
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this recently:

```
builder for ‘/nix/store/69bvnj962srw5jc32q24766h117lhqdl-node-react-typeahead-1.0.0.drv’ failed with exit code 1
error (ignored): cannot unlink ‘/nix/store/rs1wc5bpzdb760sl1sqq2l4pww7n7gxh-bin-node-sass-0.9.6.drv.chroot/proc’: Device or resource busy
error (ignored): cannot unlink ‘/nix/store/kzjcvj3s7cmf5z4h3z6wg4666zjdbz2l-bin-webpack-1.4.5.drv.chroot/proc’: Device or resource busy
error (ignored): cannot unlink ‘/nix/store/nlwhl263hv4cqb7x67fd07h65sv9hbd6-node-forever-monitor-1.2.3.drv.chroot/proc’: Device or resource busy
error: build of ‘/nix/store/69bvnj962srw5jc32q24766h117lhqdl-node-react-typeahead-1.0.0.drv’ failed
```

cc @offlinehacker 

Unless it's a problem derived by the nix upgrade.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5751
