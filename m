From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/iio: explain why you might want IIO sensor support.
Date: Sun, 15 Mar 2020 03:03:55 +0000
Message-ID: <82629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82629
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The option doesn't explain what IIO sensors are, or why you might want them. Googling mostly shows results about the "Linux Industrial I/O subsystem", and it takes a bit of digging to discover that some mobile devices use IIO sensors for orientation and illumination, and that the iio proxy that this option enables is meant to relay such events to the rest of userspace for things like automatic screen rotation.

###### Things done

Documentation-only change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82629
base-commit: 5fbf8635e3e53720f5883227bbd6d4e1c4f43240
