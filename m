From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebKitGtk needs an update
Date: Sun, 31 Jul 2016 09:44:03 +0000
Message-ID: <17308.c236420768@nixpkgs.nixlore.dev>
In-Reply-To: <17308@nixpkgs.nixlore.dev>
References: <17308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17308#issuecomment-236420768
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RamKromberg I pretty much agree. Keep 2.4 (or whichever is the latest version still supporting WebKit1) around for stuff that only uses it to render local content (and cannot use more recent webkit AND is too important to mark as broken), but otherwise always track upstream's recommended version (or pay close attention to their security advisories and bump versions accordingly).

If you care to, please go ahead with your plan.
