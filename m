From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.stateVersion behavior undocumented when containers are used
Date: Thu, 05 Oct 2017 00:48:11 +0000
Message-ID: <30056.c334329145@nixpkgs.nixlore.dev>
In-Reply-To: <30056@nixpkgs.nixlore.dev>
References: <30056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30056#issuecomment-334329145
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh crap, looks like I did same mistake! Probably using postgresql service without `system.stateVersion` should generate a warning or evaluation exception.
