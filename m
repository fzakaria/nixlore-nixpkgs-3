From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak: adding Darwin support
Date: Sun, 30 Apr 2017 12:20:41 +0000
Message-ID: <24163.c298229020@nixpkgs.nixlore.dev>
In-Reply-To: <24163@nixpkgs.nixlore.dev>
References: <24163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24163#issuecomment-298229020
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because we don't include the `-lSystem` flag into the linker flags. Let me work on this, and I can squash the commit.
