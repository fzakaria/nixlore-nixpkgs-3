From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk : init at 2.0.3
Date: Tue, 24 Oct 2017 23:05:39 +0000
Message-ID: <30750.r71700442@nixpkgs.nixlore.dev>
In-Reply-To: <30750@nixpkgs.nixlore.dev>
References: <30750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30750#pullrequestreview-71700442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
dotnet-sdk version: 2.0.3-servicing-007037
installing
post-installation fixup
stripping (with flags -S) in /nix/store/5jxn89d4nk103iqr52mf7qvgsd6s9sdv-dotnet-sdk-2.0.3/bin
patching script interpreter paths in /nix/store/5jxn89d4nk103iqr52mf7qvgsd6s9sdv-dotnet-sdk-2.0.3
/nix/store/5jxn89d4nk103iqr52mf7qvgsd6s9sdv-dotnet-sdk-2.0.3/sdk/2.0.3-servicing-007037/Roslyn/RunVbc.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash"
/nix/store/5jxn89d4nk103iqr52mf7qvgsd6s9sdv-dotnet-sdk-2.0.3/sdk/2.0.3-servicing-007037/Roslyn/RunCsc.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash"
/nix/store/5jxn89d4nk103iqr52mf7qvgsd6s9sdv-dotnet-sdk-2.0.3/sdk/2.0.3-servicing-007037/FSharp/RunFsc.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-dotnet-sdk-2.0.3.drv-0 in /nix/store/5jxn89d4nk103iqr52mf7qvgsd6s9sdv-dotnet-sdk-2.0.3...
/nix/store/5jxn89d4nk103iqr52mf7qvgsd6s9sdv-dotnet-sdk-2.0.3
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
