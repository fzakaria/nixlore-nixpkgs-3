From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 3.27.1 -> 3.27.3
Date: Mon, 16 Nov 2026 22:35:21 +0000
Message-ID: <589105.r5929066711@nixpkgs.nixlore.dev>
In-Reply-To: <589105@nixpkgs.nixlore.dev>
References: <589105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589105#pullrequestreview-5929066711
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116223521.PujOA_6_orpjtdHI6nB9CpemSd5pYzoAIUb8sW9vXQE@z>

Changes requested.

```
var oo7DaemonPaths = []string{ //nolint:gochecknoglobals
	"/usr/libexec/oo7-daemon",
	"/usr/lib/oo7-daemon",
}
```

May need patching.
