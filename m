From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do we have the release tagging policy that we do?
Date: Sat, 21 Mar 2020 13:00:07 +0000
Message-ID: <83024.c602040652@nixpkgs.nixlore.dev>
In-Reply-To: <83024@nixpkgs.nixlore.dev>
References: <83024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83024#issuecomment-602040652
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine it has to do with the `revCount` that needs to be adjusted when branching. We can't do that before branching because it would break the unstable channels.
