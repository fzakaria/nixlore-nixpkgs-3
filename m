From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Wed, 04 Apr 2018 09:36:33 +0000
Message-ID: <37864.c378540895@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-378540895
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@balsoft I'm not an expert but that would strike me as a serious bug in nix. Things that are garbage collected shouldn't be on the path in the first place. Are you sure the problem wasn't solved by the upgrade itself, or by uninstalling old versions installed by the user?
