From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Flexible target matching for darwin
Date: Fri, 27 Apr 2018 17:38:15 +0000
Message-ID: <36378.c385042050@nixpkgs.nixlore.dev>
In-Reply-To: <36378@nixpkgs.nixlore.dev>
References: <36378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36378#issuecomment-385042050
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you misunderstood.
LDC has a test suite in which two tests use gdb to test things. Those things are LDC specific.
Those tests are not done anywhere else.
