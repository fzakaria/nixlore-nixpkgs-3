From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bedrock: fix install phase
Date: Fri, 24 Apr 2015 16:11:44 +0000
Message-ID: <7538.c95981429@nixpkgs.nixlore.dev>
In-Reply-To: <7538@nixpkgs.nixlore.dev>
References: <7538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7538#issuecomment-95981429
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Dropping `-p` only causes the timestamps to not be preserved.  I fixed the `src` issue previously.
