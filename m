From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.3.0 -> 3.3.1
Date: Tue, 21 Nov 2017 23:44:49 +0000
Message-ID: <30946.c346197732@nixpkgs.nixlore.dev>
In-Reply-To: <30946@nixpkgs.nixlore.dev>
References: <30946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30946#issuecomment-346197732
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh it looks like opencv has [many](https://github.com/opencv/opencv/search?o=desc&q=protobuf&s=&state=open&type=Issues&utf8=%E2%9C%93) protobuf related issues. This one comes close: https://github.com/opencv/opencv/issues/10021. I see work is being done to fix most of them, e.g.: https://github.com/opencv/opencv/pull/9106 and https://github.com/opencv/opencv/pull/10092. Hopefully the next release has sorted this all out.
