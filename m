From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ceph: Clarify comments in tests and add source reference for the bootstraping method
Date: Sat, 09 Nov 2019 16:42:25 +0000
Message-ID: <73109.c552116417@nixpkgs.nixlore.dev>
In-Reply-To: <73109@nixpkgs.nixlore.dev>
References: <73109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73109#issuecomment-552116417
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might be obsoleted by the latest push to #72603.

At least the first comment, the one describing the reason why we nuked the ceph.target. So perhaps what we should do is that we close this PR and you just port the comment before the testscript variable to #72603?
