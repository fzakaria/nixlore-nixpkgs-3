From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpcs3: 0.0.4-8032 -> 0.0.5-6980
Date: Sun, 24 Jun 2018 21:00:51 +0000
Message-ID: <41414.c399787300@nixpkgs.nixlore.dev>
In-Reply-To: <41414@nixpkgs.nixlore.dev>
References: <41414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41414#issuecomment-399787300
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails since 2624f9079617df6b1fffda8c10f6a7a35068ecdc with
```
error: key does not contain a section: .url
```
The error does not occur when building on top of its parent commit 37aab4cbb5552bf021b20cf05d64e8ded6f3538a
