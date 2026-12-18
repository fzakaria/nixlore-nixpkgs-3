From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-ui-canonical: 0.23.1.2 -> 0.23.1.3
Date: Fri, 18 Dec 2026 19:52:12 +0000
Message-ID: <604348.r6417181643@nixpkgs.nixlore.dev>
In-Reply-To: <604348@nixpkgs.nixlore.dev>
References: <604348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604348#pullrequestreview-6417181643
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From a quick glance it seems to be working

```
nom-build -A incus-ui-canonical && incus webui --path ./result/
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
