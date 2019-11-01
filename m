From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.23-Hotfix-2 -> 1.24-Hotfix1
Date: Fri, 01 Nov 2019 23:56:12 +0000
Message-ID: <72409.r310739672@nixpkgs.nixlore.dev>
In-Reply-To: <72409@nixpkgs.nixlore.dev>
References: <72409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72409#pullrequestreview-310739672
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you also remove `unzip` from build inputs?
It was added for zip source archive but we're back to fetching bzip2
