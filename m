From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskjuggler: add 3.5.0, keep 2.4.3
Date: Thu, 28 Jul 2016 04:25:33 +0000
Message-ID: <9672.c235797737@nixpkgs.nixlore.dev>
In-Reply-To: <9672@nixpkgs.nixlore.dev>
References: <9672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9672#issuecomment-235797737
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

taskjuggler-3 is fine; the failure is taskjuggler-2, which is broken already.  I wanted to preserve it because tj-3 is a complete rewrite and lacks tj-2's GUI.  I admit I'm not using tj at all now, so I'm not terribly interested in fixing tj-2.  Since that's the case, I'll drop tj-2 if you prefer.
