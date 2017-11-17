From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czmq: Fix build with gcc-7
Date: Fri, 17 Nov 2017 10:01:48 +0000
Message-ID: <31765.c345199144@nixpkgs.nixlore.dev>
In-Reply-To: <31765@nixpkgs.nixlore.dev>
References: <31765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31765#issuecomment-345199144
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, to master and staging.  We would better not merge gcc-7 to staging yet, as staging is meant for things ready to be merged to master.  And this week I even see lots of failures on staging...
