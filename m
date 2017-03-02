From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update and improve Mono
Date: Thu, 02 Mar 2017 06:44:06 +0000
Message-ID: <23295.c283570622@nixpkgs.nixlore.dev>
In-Reply-To: <23295@nixpkgs.nixlore.dev>
References: <23295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23295#issuecomment-283570622
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `boogie`; its build now fails with the following error (and 12 other similar ones):

> BigDecTests.cs(28,10): error CS0616: `NUnit.Framework.TestCase': is not an attribute class

This probably comes from an API change in the `NUnit` library.
