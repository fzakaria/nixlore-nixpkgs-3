From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [RFC/WIP] multiple-outputs: Change the order of outputs to have binaries in the primary output
Date: Tue, 30 Aug 2016 02:34:32 +0000
Message-ID: <14766.c243316238@nixpkgs.nixlore.dev>
In-Reply-To: <14766@nixpkgs.nixlore.dev>
References: <14766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14766#issuecomment-243316238
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and cc @zimbatm for the Ruby change (https://github.com/NixOS/nixpkgs/pull/14766/commits/ba6d94e6a54b758e8eff6d94a3b04707058e0862). Does this rename sound good, or would some other name be better?

Reason for changing is that the name `dev` is used in the multiple-outputs stuff and causes problem there.

Also, any documentation references to update? Didn't notice any but the name `dev` is not very greppable.
