From: "rschaffar" <rschaffar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gogcli: 0.49.0 -> 0.52.0
Date: Mon, 28 Dec 2026 14:12:18 +0000
Message-ID: <607824.r6531600213@nixpkgs.nixlore.dev>
In-Reply-To: <607824@nixpkgs.nixlore.dev>
References: <607824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607824#pullrequestreview-6531600213
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks @caverav for taking care of this update! Happy to have another
co-maintainer on board. 🙂

FYI, I usually wait for @r-ryantm to open the update PR automatically,
since that allows me to approve it and trigger the merge directly
through the nixpkgs merge bot without needing a committer.

I've reviewed the changes and independently tested the package on
x86_64-linux and aarch64-linux.

### Test results

| Platform | Build | Version test |
|---|---|---|
| x86_64-linux (local) | ✅ | ✅ |
| x86_64-linux (GHA) | ✅ | ✅ |
| aarch64-linux (GHA) | ✅ | ✅ |
| aarch64-darwin (GHA) | No runner available | Not run |

[GitHub Actions logs](https://github.com/rschaffar/nixpkgs-review-gha/actions/runs/52301260394)

@kirillrdy Would you mind taking a look when you have time?

Reviewed-by: rschaffar <rschaffar@users.noreply.github.com>
