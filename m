From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restoring OpenCL support in Mesa
Date: Tue, 11 Jun 2019 09:44:43 +0000
Message-ID: <62933.c500768948@nixpkgs.nixlore.dev>
In-Reply-To: <62933@nixpkgs.nixlore.dev>
References: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-500768948
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  I'm fairly confident the offending line is this one: https://github.com/mesa3d/mesa/blob/18.3/src/gallium/auxiliary/pipe-loader/pipe_loader_drm.c#L156

Trying to figure out whether that can be changed.
