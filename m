From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ceph: Rename old ceph test and add new multi-node test
Date: Fri, 01 Nov 2019 20:50:57 +0000
Message-ID: <72094.c548946193@nixpkgs.nixlore.dev>
In-Reply-To: <72094@nixpkgs.nixlore.dev>
References: <72094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72094#issuecomment-548946193
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb 
Now both tests are written with the framework of an authoritative dataset in the beginning being used to store the constants and then substituted into the testscript and configuration as needed.
