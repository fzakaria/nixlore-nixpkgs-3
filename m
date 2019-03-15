From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odyssey: init at 2019-03-12
Date: Fri, 15 Mar 2019 15:50:06 +0000
Message-ID: <57576.r215111667@nixpkgs.nixlore.dev>
In-Reply-To: <57576@nixpkgs.nixlore.dev>
References: <57576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57576#pullrequestreview-215111667
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When it tries to build for the aarch64 architecture there is an error:
```
#  error unsupported architecture
```
Can you please look into the error, or restrict the meta.platforms to not include aarch64?
