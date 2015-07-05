From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to build due to missing symbol com.google.protobuf.ProtocolStringList
Date: Sun, 05 Jul 2015 02:25:19 +0000
Message-ID: <8194.c118571326@nixpkgs.nixlore.dev>
In-Reply-To: <8194@nixpkgs.nixlore.dev>
References: <8194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8194#issuecomment-118571326
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution here is to build against protobuf2_5 instead of just protobuf, which is the latest.
