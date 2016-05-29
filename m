From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: Create an empty machine-id file
Date: Sun, 29 May 2016 16:33:37 +0000
Message-ID: <15808.c222369671@nixpkgs.nixlore.dev>
In-Reply-To: <15808@nixpkgs.nixlore.dev>
References: <15808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15808#issuecomment-222369671
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests currently block security update from getting to unstable-small. The PR seems unlikely to break anything, so I would merge it immediately. (Strangely enough, the big branches don't depend on container tests.)
