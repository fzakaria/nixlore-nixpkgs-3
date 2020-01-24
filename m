From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixpkgs support warnings
Date: Fri, 24 Jan 2020 00:24:57 +0000
Message-ID: <77434.c577940706@nixpkgs.nixlore.dev>
In-Reply-To: <77434@nixpkgs.nixlore.dev>
References: <77434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77434#issuecomment-577940706
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why keep a statefile in the repository when we can do something smarter like read the already existing `lib.version` and infer the deprecation time from that?
