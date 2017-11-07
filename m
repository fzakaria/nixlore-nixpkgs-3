From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: singularity: update to 2.4
Date: Tue, 07 Nov 2017 01:23:48 +0000
Message-ID: <31343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31343
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a bit of a problem updating singularity to 2.4, as many of the helper scripts calls - e.g. to cat and egrep - need patching of the path. Did anyone try their hands on updating the package?

My current work can be found at https://github.com/Moredread/nixpkgs/tree/singularity-2.4 but I'm not sure whether substituting is the correct option. Is there a more automated way?

cc @jbedo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31343
