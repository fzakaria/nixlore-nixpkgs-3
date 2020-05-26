From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics disturbances and tearing in Firefox, OBS, and others
Date: Tue, 26 May 2020 04:50:52 +0000
Message-ID: <85663.c633806089@nixpkgs.nixlore.dev>
In-Reply-To: <85663@nixpkgs.nixlore.dev>
References: <85663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85663#issuecomment-633806089
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same effect as on video on laptop with Intel HD 620, seen in Telegram program. Temporary fixed by `services.picom.enable = true;`
