From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm fails to start on 17.03, master
Date: Fri, 24 Mar 2017 00:15:36 +0000
Message-ID: <24246.c288898179@nixpkgs.nixlore.dev>
In-Reply-To: <24246@nixpkgs.nixlore.dev>
References: <24246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24246#issuecomment-288898179
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked 056db1c725be6d9db031dcc420c41cc30b36028b onto nixos-17.03-small (b1097b9cb3ab040badf526e9d15cfe798442d910) and ... it works! :+1:

(as far as I'm concerned this issue can be closed, but it seems worth waiting for the fix to reach nixos-17.03-small as far as release-blocking goes; it's possible (if unlikely) that the current release-17.03, once evaluation is fixed, won't work due to other commits)
