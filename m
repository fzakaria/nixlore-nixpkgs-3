From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veracrypt: 1.22 -> 1.23 / truecrypt: remove and alias to veracrypt
Date: Thu, 25 Oct 2018 17:55:27 +0000
Message-ID: <49074.r168510623@nixpkgs.nixlore.dev>
In-Reply-To: <49074@nixpkgs.nixlore.dev>
References: <49074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49074#pullrequestreview-168510623
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. You might consider allowing the `wxGUI` to be passed in, but if it is, failing with a nicer error message.

Reviewed-by: ryantm <ryantm@users.noreply.github.com>
