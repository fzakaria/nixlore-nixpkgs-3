From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mark packages as broken: asterisk, cryptopp, redmine, moodle, opera, openstack-neutron, mesos
Date: Wed, 28 Sep 2016 13:03:49 +0000
Message-ID: <19040.c250160169@nixpkgs.nixlore.dev>
In-Reply-To: <19040@nixpkgs.nixlore.dev>
References: <19040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19040#issuecomment-250160169
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsetting `meta.broken` will be trivial for anyone who manages to fix a package. Better have them marked than being vulnerable silently.
