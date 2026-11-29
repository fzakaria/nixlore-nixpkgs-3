From: "CoderDayton" <CoderDayton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Sun, 29 Nov 2026 15:44:36 +0000
Message-ID: <595036.c7258330549@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#issuecomment-7258330549
X-GitHub-Login: CoderDayton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129154436.hGS789xx1DAQ4hVMrX_o3reyTxKzS0w3Of4KGFdZB3c@z>

Yes, please add me as a maintainer. I'm not one yet, so feel free to add a "maintainers: add coderdayton" commit to this PR:

```nix
  coderdayton = {
    name = "vii";
    github = "CoderDayton";
    githubId = 10456570;
  };
```

On the license: I'm fine with my parts of packaging/nix/package.nix being used in nixpkgs under MIT, and you don't need to credit me. I didn't write all of it, though. @techs-sus wrote the original and @komaruworld made a few changes, so could you two confirm you're OK with MIT here too? If that takes a while, writing the expression from scratch instead of starting from ours would also avoid the question.
