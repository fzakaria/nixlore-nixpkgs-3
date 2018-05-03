From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib{std,}c++: Fix setup hooks for cross
Date: Thu, 03 May 2018 22:24:34 +0000
Message-ID: <39947.c386455295@nixpkgs.nixlore.dev>
In-Reply-To: <39947@nixpkgs.nixlore.dev>
References: <39947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39947#issuecomment-386455295
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hooray!

At a glance it seems  a lot of setup-hooks (not just these, but elsewhere) have similar code copied around to handle cross properly.  Is there perhaps a way that can be abstracted to a single place?
Something to think about / put on the TODO O:).
