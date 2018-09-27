From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Thu, 27 Sep 2018 14:46:43 +0000
Message-ID: <45727.c425120954@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-425120954
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, fixed ceph and wiredtiger (they hadn't matched my sed expression).
